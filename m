From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylance: requires C++ protobuf rather than Python
Date: Mon, 21 Oct 2024 13:48:03 +0000
Message-ID: <349950.c2426739008@nixpkgs.nixlore.dev>
In-Reply-To: <349950@nixpkgs.nixlore.dev>
References: <349950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349950#issuecomment-2426739008
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like those downstream packages need a similar type of change, as both lance and graphrag are complaining about missing protoc.
