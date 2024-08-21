From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Garbled video output after an update
Date: Wed, 21 Aug 2024 11:50:02 +0000
Message-ID: <334616.c2301860710@nixpkgs.nixlore.dev>
In-Reply-To: <334616@nixpkgs.nixlore.dev>
References: <334616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334616#issuecomment-2301860710
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, changing drivers to `modesetting` solves the problem.

> Speaking of your AMDGPU: Your display(s) appear to be connected to the Intel GPU here as glxinfo exclusively shows its driver info, is that intended?

Honestly I have no idea.
