From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Sun, 16 Feb 2025 16:16:16 +0000
Message-ID: <380203.c2661505368@nixpkgs.nixlore.dev>
In-Reply-To: <380203@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#issuecomment-2661505368
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This workaround has been working for me

The better alternative would probably be to re-enable vendoring if spirv-headers.version is below `1.4.305`, as the compatible version is already vendored in shader-slang. We already did this for a previous version of shader-slang depending on unreleased headers.
