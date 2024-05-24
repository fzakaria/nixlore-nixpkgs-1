From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set max cores for Blender build
Date: Fri, 24 May 2024 18:36:03 +0000
Message-ID: <314252.c2130145976@nixpkgs.nixlore.dev>
In-Reply-To: <314252@nixpkgs.nixlore.dev>
References: <314252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314252#issuecomment-2130145976
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your response. I thought if it used cmake, than mkDerivation would be able to give the controls with the -j flag and such. Anyways, I ended up going with the bonus tmp swap file and it worked but I don't really want to create an extra swap file just for this. I'm curious though what you mean by reducing the number of cores. How do I do that?
