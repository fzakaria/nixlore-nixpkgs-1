From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-mux-ctrl: add shell completions
Date: Thu, 08 Aug 2024 02:51:00 +0000
Message-ID: <333120.rc1708478352@nixpkgs.nixlore.dev>
In-Reply-To: <333120.rc1708462814@nixpkgs.nixlore.dev>
References: <333120@nixpkgs.nixlore.dev> <333120.rc1708462814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333120#discussion_r1708478352
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
> @@ -10,19 +10,21 @@ stdenv.mkDerivation rec {
> [...]
>      install -D -m 644 ../doc/man/sd-mux-ctrl.1 $out/share/man/man1/sd-mux-ctrl.1
> +    installShellCompletion --cmd sd-mux-ctrl \
> +      --bash ../etc/bash_completion.d/sd-mux-ctrl
>    '';
>  
>    meta = with lib; {
>      description = "Tool for controlling multiple sd-mux devices";
>      homepage = "https://wiki.tizen.org/SD_MUX";

I can't even resolve that domain, not sure
```
=> dig wiki.tizen.org

; <<>> DiG 9.18.27 <<>> wiki.tizen.org
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NXDOMAIN, id: 47343
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 0, ADDITIONAL: 1

;; OPT PSEUDOSECTION:
; EDNS: version: 0, flags:; udp: 65494
;; QUESTION SECTION:
;wiki.tizen.org.                        IN      A

;; Query time: 2 msec
;; SERVER: 127.0.0.53#53(127.0.0.53) (UDP)
;; WHEN: Thu Aug 08 10:50:28 CST 2024
;; MSG SIZE  rcvd: 43
```
