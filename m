From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add fido2luks options
Date: Thu, 21 Dec 2023 08:13:03 +0000
Message-ID: <263631.c1865833525@nixpkgs.nixlore.dev>
In-Reply-To: <263631@nixpkgs.nixlore.dev>
References: <263631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263631#issuecomment-1865833525
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

An alternative would be to use an attribute set with arbitrary keys like it is done with `settings` to anticipate new command line options.

I only added some documentation on how to use FIDO2 with systemd initrd and systemd-cryptenroll. There also is documentation on FIDO2 with the default initrd which you may want to update with the new options. https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/luks-file-systems.section.md#fido2-sec-luks-file-systems-fido2

On December 20, 2023 11:13:06 PM GMT+01:00, Janik ***@***.***> wrote:
>cc @dadada since you worked a bunch with this iirc
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/263631#issuecomment-1865213435
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
