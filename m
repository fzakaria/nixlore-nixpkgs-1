From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CDI devices are not exposed to containers in Docker rootless with nvidia-container-toolkit
Date: Thu, 05 Dec 2024 07:40:44 +0000
Message-ID: <339999.c2519474503@nixpkgs.nixlore.dev>
In-Reply-To: <339999@nixpkgs.nixlore.dev>
References: <339999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339999#issuecomment-2519474503
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed at https://github.com/moby/moby/pull/48541, and backported to 25.x, 26.x and 27.x. Presumably it will be part of the following releases:

- v25.0.7
- v26.1.6
- v27.4.0 (given it's on v27.4.0-rc.4 already)
