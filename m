From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualboxKvm: init
Date: Thu, 22 Feb 2024 10:23:49 +0000
Message-ID: <288579.c1959138053@nixpkgs.nixlore.dev>
In-Reply-To: <288579@nixpkgs.nixlore.dev>
References: <288579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288579#issuecomment-1959138053
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least @tfc has reported that the tests don't work for him. This is probably a bug or related to nested virtualization. We can consider making them optional for now. VirtualBox KVM is still pretty new and somewhat experimental in the less well-trodden paths, so issues are expected.
