From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: bootstrap from CLISP on supported systems
Date: Thu, 26 Oct 2023 03:27:32 +0000
Message-ID: <263065.c1780357512@nixpkgs.nixlore.dev>
In-Reply-To: <263065@nixpkgs.nixlore.dev>
References: <263065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263065#issuecomment-1780357512
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we bump the timeout somehow? Doesn't this build failure mean it's not in the binary cache, now?
