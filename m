From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.7.0 -> 0.9.0
Date: Fri, 02 May 2025 09:55:08 +0000
Message-ID: <402418.c2846830308@nixpkgs.nixlore.dev>
In-Reply-To: <402418@nixpkgs.nixlore.dev>
References: <402418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402418#issuecomment-2846830308
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea was to unpack ([pkg_pfs_tool](https://github.com/flatz/pkg_pfs_tool)) the .pkg file after unzipping it. I have [packaged](https://gist.github.com/so-lar-is/068e8a9b713dfcc98b167ff4b1909103) it successfully but unpacking the sample file still failed due to missing keys. Unfortunately I don't know exactly how encryption/signing works with these homebrew packages but maybe someone more knowledgable can use this approach to make the test work again.
