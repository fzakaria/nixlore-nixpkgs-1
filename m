From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Sun, 13 Oct 2024 21:37:56 +0000
Message-ID: <346219.c2409140522@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2409140522
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did, almost exact same error
```
Oct 13 23:36:25 chmura systemd[1]: Starting Set up the state directory for FreshRSS before use...
Oct 13 23:36:26 chmura freshrss-config-start[209422]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 23:36:26 chmura freshrss-config-start[209422]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 23:36:26 chmura freshrss-config-start[209422]: ℹ️ Remember to re-apply the appropriate access rights, such as:        sudo cli/access-permissions.sh
Oct 13 23:36:26 chmura freshrss-config-start[209456]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 23:36:26 chmura freshrss-config-start[209456]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 23:36:26 chmura freshrss-config-start[209456]: FreshRSS seems to be already installed!
Oct 13 23:36:26 chmura freshrss-config-start[209456]: Please use `./cli/reconfigure.php` instead.
Oct 13 23:36:26 chmura systemd[1]: freshrss-config.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
Oct 13 23:36:26 chmura systemd[1]: freshrss-config.service: Failed with result 'exit-code'.
Oct 13 23:36:26 chmura systemd[1]: Failed to start Set up the state directory for FreshRSS before use.
```
