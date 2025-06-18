From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvncserver: 0.9.14 -> 0.9.15
Date: Wed, 18 Jun 2025 16:10:59 +0000
Message-ID: <417844.c2984873123@nixpkgs.nixlore.dev>
In-Reply-To: <417844@nixpkgs.nixlore.dev>
References: <417844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417844#issuecomment-2984873123
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the missing dep for animeko seems to be fallout from libxml2 update: They updated their .so-name which breaks here.
