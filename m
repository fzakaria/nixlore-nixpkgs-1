From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jupyter related packages updates
Date: Mon, 01 Jan 2024 01:08:00 +0000
Message-ID: <277311.c1873082327@nixpkgs.nixlore.dev>
In-Reply-To: <277311@nixpkgs.nixlore.dev>
References: <277311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277311#issuecomment-1873082327
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why there is a conflict in ofborg, but there is no problem with my local machine.

       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'jupyter_server_terminals':
       >        jupyter_server_terminals 0.5.1 (/nix/store/kwp7ypkaij598w8j54rksl09blfkmvfy-python3.11-jupyter-server-terminals-0.5.1/lib/python3.11/site-packages/jupyter_server_terminals-0.5.1.dist-info)
       >   jupyter_server_terminals 0.5.1 (/nix/store/zpr979cv841mkxaivxbp3pr13mw6bfl0-python3.11-jupyter-server-terminals-0.5.1/lib/python3.11/site-packages/jupyter_server_terminals-0.5.1.dist-info)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/r4a5wz1s19pj0xclfpri08l8759lhpmn-python3.11-jupyter-server-terminals-0.5.1.drv'.
