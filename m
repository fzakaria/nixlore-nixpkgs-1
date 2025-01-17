From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypipe: 0.92 -> 0.10.0
Date: Fri, 17 Jan 2025 19:42:21 +0000
Message-ID: <373212.c2599073806@nixpkgs.nixlore.dev>
In-Reply-To: <373212@nixpkgs.nixlore.dev>
References: <373212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373212#issuecomment-2599073806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

egl-wayland is a nvidia specific library which is not required here. I also cleaned out some other things which are not required. Please test #374615
