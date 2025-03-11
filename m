From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Crash on launch
Date: Tue, 11 Mar 2025 11:18:00 +0000
Message-ID: <388300.c2713753150@nixpkgs.nixlore.dev>
In-Reply-To: <388300@nixpkgs.nixlore.dev>
References: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2713753150
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that GPU is not supported by Blender 4.3. I think you should be able to use Blender 3.6 LTS, but you will have to either build it yourself, or use the binary build (e.g. from [this flake](https://github.com/edolstra/nix-warez/blob/91297beb20864e611af6017c5eeef1b4564d7157/blender/flake.nix)). See [Blender system requirements](https://www.blender.org/download/requirements/) for more details.
