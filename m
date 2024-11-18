From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire tests failing due to lack of ALSA plugin configuration
Date: Mon, 18 Nov 2024 16:03:18 +0000
Message-ID: <357004.c2483470443@nixpkgs.nixlore.dev>
In-Reply-To: <357004@nixpkgs.nixlore.dev>
References: <357004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357004#issuecomment-2483470443
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue, the test really doesn't like running in a VM, and we currently don't have a good way to skip it, because the test runner doesn't provide one.
