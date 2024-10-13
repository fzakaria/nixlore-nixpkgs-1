From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreshRSS module hard dependent on Nginx
Date: Sun, 13 Oct 2024 20:40:07 +0000
Message-ID: <346219.c2409117706@nixpkgs.nixlore.dev>
In-Reply-To: <346219@nixpkgs.nixlore.dev>
References: <346219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346219#issuecomment-2409117706
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did, that PR changes nothing
```
Oct 13 22:38:40 chmura systemd[1]: Starting Set up the state directory for FreshRSS before use...
Oct 13 22:38:41 chmura freshrss-config-start[164031]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 22:38:41 chmura freshrss-config-start[164031]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 22:38:41 chmura freshrss-config-start[164031]: FreshRSS deprecation warning: the CLI option(s): default_user, base_url, auth_type are deprecated and will be removed in a future release. Use: default-user, base-url, auth-type instead
Oct 13 22:38:41 chmura freshrss-config-start[164031]: Reconfiguring FreshRSS…
Oct 13 22:38:42 chmura freshrss-config-start[164128]: Warning: scandir(/nix/store/4j0pgzgk1w07fqrgjk4bcn5mx4xgrc6a-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 22:38:42 chmura freshrss-config-start[164128]: Warning: scandir(): (errno 2): No such file or directory in /nix/store/3h4zxqkknnwd4m83zizixyafw7qhdnws-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
Oct 13 22:38:42 chmura freshrss-config-start[164128]: FreshRSS error: user not found: admin
Oct 13 22:38:42 chmura systemd[1]: freshrss-config.service: Main process exited, code=exited, status=1/FAILURE
Oct 13 22:38:42 chmura systemd[1]: freshrss-config.service: Failed with result 'exit-code'.
Oct 13 22:38:42 chmura systemd[1]: Failed to start Set up the state directory for FreshRSS before use.
```
