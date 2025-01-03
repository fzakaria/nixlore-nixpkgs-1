From: "akostadinov" <akostadinov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ark can't password protect zip files
Date: Fri, 03 Jan 2025 18:11:21 +0000
Message-ID: <285694.c2569629281@nixpkgs.nixlore.dev>
In-Reply-To: <285694@nixpkgs.nixlore.dev>
References: <285694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285694#issuecomment-2569629281
X-GitHub-Login: akostadinov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant , Could you provide any insight about this decision? Password protected ZIPs are a reasonable option to keep documents locally. Especially if 7z is used IIRC it uses AES for encryption. And is easier to add/remove files unlike any archive that was passed through gpg.
