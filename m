From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{langchain,langchain-core,langchain-community,langchain-openai} update to latest 20241023
Date: Thu, 24 Oct 2024 01:18:56 +0000
Message-ID: <350758.c2434006536@nixpkgs.nixlore.dev>
In-Reply-To: <350758@nixpkgs.nixlore.dev>
References: <350758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350758#issuecomment-2434006536
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package build failures above are due to opentelemetry-python being stuck on protobuf 4.
