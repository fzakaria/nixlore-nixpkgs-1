From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 05:35:42 +0000
Message-ID: <369304.c2568714782@nixpkgs.nixlore.dev>
In-Reply-To: <369304@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#issuecomment-2568714782
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that works 
but unfortunately the source root is `epson-inkjet-printer-escpr-1.8.6`, but the stripped directory becomes `/nix/store/972jwlhgjhxq3gq3xmcbzqlw8gzjqfry-epson-inkjet-printer-escpr-1.8.6-1`

The extra `-1`. 
Epson and their weird naming schemes.

Maybe this is fine for now, unless there is some other source root env variable I'm not aware of
