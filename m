From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Sat, 16 Nov 2024 18:57:22 +0000
Message-ID: <327063.c2480736771@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2480736771
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/349360 got merged, I believe we can start removing these Cargo.locks from our tarballs

Started with https://github.com/NixOS/nixpkgs/pull/356385 https://github.com/NixOS/nixpkgs/pull/356539

Though we probably need a script to migrate all of them
