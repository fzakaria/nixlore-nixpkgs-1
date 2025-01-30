From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_oc: add driver runpath hook
Date: Thu, 30 Jan 2025 17:50:30 +0000
Message-ID: <377684.c2625183399@nixpkgs.nixlore.dev>
In-Reply-To: <377684@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684#issuecomment-2625183399
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a compiled package, you could just use the `addDriverRunpath` as a `nativeBuildInput` directly to patch the RPATH. That should work as well.
