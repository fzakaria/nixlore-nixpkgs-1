From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11-protobuf: unbreak
Date: Tue, 06 May 2025 20:46:48 +0000
Message-ID: <404719.c2855934210@nixpkgs.nixlore.dev>
In-Reply-To: <404719@nixpkgs.nixlore.dev>
References: <404719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404719#issuecomment-2855934210
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or-tools requires protobuf to be built with the same version of abseil-cpp as it uses; it will not link otherwise. So the pin within or-tools will still be needed.
