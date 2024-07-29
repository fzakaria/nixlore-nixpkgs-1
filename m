From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add airgap images to passthru attributes
Date: Mon, 29 Jul 2024 19:54:06 +0000
Message-ID: <330838.c2256780695@nixpkgs.nixlore.dev>
In-Reply-To: <330838@nixpkgs.nixlore.dev>
References: <330838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330838#issuecomment-2256780695
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Push back if this would be unnecessary, but my knee-jerk reaction would be to not have the end users have to select an architecture as part of pulling the airgap images and instead have it package/pull the image based on the hostPlatform/system of the built k3s package. Thoughts?

Yes, I think this would make a lot of sense. I will implement this, use less hard-coded stuff in the builder script and add a test.
