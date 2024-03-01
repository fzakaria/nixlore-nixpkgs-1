From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot EFI image in shielded for google compute engine
Date: Fri, 01 Mar 2024 11:02:03 +0000
Message-ID: <292521.c1972981257@nixpkgs.nixlore.dev>
In-Reply-To: <292521@nixpkgs.nixlore.dev>
References: <292521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292521#issuecomment-1972981257
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do "shielded VM"s require secure boot? If so, that simply won't work; the image is not signed and even if you could, you'd need access to a key that Google's servers trust.
