From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] meshlab: 2022.02 -> 2023.12
Date: Tue, 16 Apr 2024 21:56:56 +0000
Message-ID: <299049.c2059983928@nixpkgs.nixlore.dev>
In-Reply-To: <299049@nixpkgs.nixlore.dev>
References: <299049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299049#issuecomment-2059983928
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About testing: on linux, I can import pymeshlab and use, with eg. https://gist.github.com/nim65s/295bc6eda86dc8250e982dac566a96f5#file-lighter-meshes-py to reduce some meshes. 

I can also open a meshlab gui and use it to load a mesh, but I don't have the icons in the app, and the 3D view is full black. I have the same issue with the package before this PR, so maybe something is wrong with my setup, or meshlab was just broken before.

Blender GUI also seems to work fine, but I'm not sure how to specifically test openUSD inside blender.
