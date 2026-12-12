From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Sat, 12 Dec 2026 13:12:24 +0000
Message-ID: <473285.c7652187600@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#issuecomment-7652187600
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply! It's been a particularly tough month, and I haven't had much time to work on this. :/

I've now addressed @SuperSandro2000 's feedback, updated Jelu to v0.90.5, and rebased against upstream master.

Both the frontend and backend are now built from source, the upstream tests are enabled, and the NixOS test uses containers.

The package build, upstream tests, NixOS integration test and reproducibility check all passed locally.

Thanks for your patience and for following up! :)
