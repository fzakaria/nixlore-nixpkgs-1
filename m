From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx: Mark broken on python >= 3.12
Date: Wed, 19 Feb 2025 20:54:23 +0000
Message-ID: <383459.c2669737494@nixpkgs.nixlore.dev>
In-Reply-To: <383459@nixpkgs.nixlore.dev>
References: <383459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383459#issuecomment-2669737494
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake -- I was building from source (seeing what it would take to move off Pydantic_1) and it was breaking due to an oudated `setuptools`.
