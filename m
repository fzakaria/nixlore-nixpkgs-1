From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Fri, 31 May 2024 18:13:31 +0000
Message-ID: <316216.c2142756855@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2142756855
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. It works now. But if I run spotify in terminal, these messages still exist.
```console
/etc/profiles/per-user/nomad/bin/spotify: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /etc/profiles/per-user/nomad/bin/spotify)
/nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped)
/nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped)
Opening in existing browser session.
```
