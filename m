From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Wed, 06 Dec 2023 01:56:11 +0000
Message-ID: <269358.c1841950934@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1841950934
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar now I have rebased onto latest master and tried to build and it was successful. I wonder if some latest `python-updates` fixed the previous issue?
```
f7baec0590c4 (HEAD -> linien) linien: init at 1.0.0
2bea1bc0f98b (upstream/master, origin/master, origin/HEAD, master) Merge pull request #270726 from atorres1985-contrib/openshot
```
```
Rewriting #!/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/bin/python3.11 to #!/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6
wrapping `/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0/bin/linien'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
postPatchMkspecs
/nix/store/v6g3if1sxmwyf0c59dh8nb2xcn35khx6-linien-gui-1.0.0
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
linien_gui.app                 INFO     Starting Linien GUI
```
