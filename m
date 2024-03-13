From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setupCudaHook: detect incompatible components (e.g. cudatoolkit and cuda_nvcc)
Date: Wed, 13 Mar 2024 17:52:46 +0000
Message-ID: <295649.c1995175013@nixpkgs.nixlore.dev>
In-Reply-To: <295649@nixpkgs.nixlore.dev>
References: <295649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295649#issuecomment-1995175013
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like the idea of this, but it'd be preferable to simply phase out cudatoolkit, no?

Agreed, but i think this is a subject for a separate discussion.

We should also probably detect when we're using redist components from different cuda releases. I updated the description accordingly
