From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: move to hyper backend
Date: Thu, 21 Nov 2024 13:56:45 +0000
Message-ID: <357409.c2491260022@nixpkgs.nixlore.dev>
In-Reply-To: <357409@nixpkgs.nixlore.dev>
References: <357409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357409#issuecomment-2491260022
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can, in theory, but we'd have to pull Rust into the bootstrap, which is a long and rather painful process, or we'd need to have two differently behaving versions of curl in the bootstrap and the final system, which is also not great.
