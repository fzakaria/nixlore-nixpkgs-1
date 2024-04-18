From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Thu, 18 Apr 2024 07:40:53 +0000
Message-ID: <270372.c2063228140@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2063228140
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project has included the [`7zz` binary executables in the repo](https://github.com/Nexus-Mods/NexusMods.App/tree/main/src/ArchiveManagement/NexusMods.FileExtractor/runtimes). I'll try to overwrite that with the nixpkgs one.

Update: Done! That fixed a bunch of tests, only one to go!!
