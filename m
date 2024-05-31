From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: signon-plugin-oauth2
Date: Fri, 31 May 2024 15:38:08 +0000
Message-ID: <263299.c2142519450@nixpkgs.nixlore.dev>
In-Reply-To: <263299@nixpkgs.nixlore.dev>
References: <263299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263299#issuecomment-2142519450
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, this is the journal --user output when trying to add a Google account to kio-gdrive/dolphin:
```
May 31 12:16:23 kcmshell6[470483]: "google"
May 31 12:16:23 kcmshell6[470483]: Looking for plugin ""
May 31 12:16:23 kcmshell6[470483]: Starting auth session with "oauth2"
May 31 12:16:23 signonpluginprocess[470955]: "Failed to load /nix/store/fv87nlxmphp7py51ywzfk4pbns0xmylf-signond-8.61-unstable-2023-11-24/lib/signon/liboauth2plugin.so (reason: Cannot load library /nix/store/fv87nlxmphp7py51ywzfk4pbns0xmylf-signond-8.61-unstable-2023-11-24/lib/signon/liboauth2plugin.so: /nix/store/fv87nlxmphp7py51ywzfk4pbns0xmylf-signond-8.61-unstable-2023-11-24/lib/signon/haswell/libliboauth2plugin.so: cannot open shared object file: No such file or directory)"
May 31 12:16:23 kcmshell6[470483]: Error:
May 31 12:16:23 kcmshell6[470483]:          "Authentication method is not known."
```
