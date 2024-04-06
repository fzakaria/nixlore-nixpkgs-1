From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with package: clockify (four errors, details inside)
Date: Sat, 06 Apr 2024 05:27:32 +0000
Message-ID: <297769.c2040973620@nixpkgs.nixlore.dev>
In-Reply-To: <297769@nixpkgs.nixlore.dev>
References: <297769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297769#issuecomment-2040973620
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, as we are picking this from a .deb and setting a flag to recognize the `app.asar` through Electron, troubleshooting this is complicated.

I have found they now offer an AppImage. I'd rather change the source to that AppImage.
