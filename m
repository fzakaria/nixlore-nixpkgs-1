From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive
Date: Sat, 16 Mar 2024 12:22:00 +0000
Message-ID: <293315.c2001970897@nixpkgs.nixlore.dev>
In-Reply-To: <293315@nixpkgs.nixlore.dev>
References: <293315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293315#issuecomment-2001970897
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Possibly related info](https://github.com/szagoruyko/torch-opencv-demos/issues/11#issuecomment-250527429):
> this happens because protobuf library cannot be loaded twice

Looks like we pulled in two instances of protobuf while building dependencies for kdenlive/melt?
