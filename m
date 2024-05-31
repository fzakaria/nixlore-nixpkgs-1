From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Fri, 31 May 2024 20:44:43 +0000
Message-ID: <316216.c2142954190@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2142954190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see those libcurl messages too but Spotify works just fine for me.

On Fri, May 31 2024 at 11:13:54 -07:00:00, A1ca7raz 
***@***.***> wrote:
> Weird. It works now. But if I run spotify in terminal, these messages 
> still exist.
> 
> /etc/profiles/per-user/nomad/bin/spotify: 
> /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: 
> no version information available (required by 
> /etc/profiles/per-user/nomad/bin/spotify)
> /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped: 
> /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: 
> no version information available (required by 
> /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped)
> /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped: 
> /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: 
> no version information available (required by 
> /nix/store/l72qxf07psgfwdj7f9pjdvmdn6drbpad-spicetify-Dribbblish/share/spotify/.spotify-wrapped)
> Opening in existing browser session.
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you were mentioned.Message ID: 
> ***@***.***>
>
