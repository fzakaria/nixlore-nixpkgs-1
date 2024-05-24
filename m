From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set max cores for Blender build
Date: Fri, 24 May 2024 11:46:24 +0000
Message-ID: <314252.c2129330069@nixpkgs.nixlore.dev>
In-Reply-To: <314252@nixpkgs.nixlore.dev>
References: <314252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314252#issuecomment-2129330069
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blender uses cmake. You may want to make sure that you adjust number of cores, not number of jobs. Adding swap file may help you get through the build.
