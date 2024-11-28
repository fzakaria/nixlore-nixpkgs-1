From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Thu, 28 Nov 2024 09:10:08 +0000
Message-ID: <359755.c2505608137@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#issuecomment-2505608137
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `metal_internal_shader_compilation_supported` is a proper gn arg, since it's not in `declare_args`, unlike `angle_enable_swiftshader` and others:

https://github.com/google/angle/blob/2dc072ec71ccba7464600b8a84d6ef98623eb319/gni/angle.gni#L233-L238
