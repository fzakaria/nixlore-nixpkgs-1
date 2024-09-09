From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add version test
Date: Mon, 09 Sep 2024 10:30:45 +0000
Message-ID: <340117.c2337744841@nixpkgs.nixlore.dev>
In-Reply-To: <340117@nixpkgs.nixlore.dev>
References: <340117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340117#issuecomment-2337744841
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did you felt this change is needed?

No particular reason, it was originally part of #306616, and I still believe that having a minimal test to ensure that the generated binary can be executed is valuable.
