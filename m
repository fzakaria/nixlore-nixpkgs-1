From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Sat, 14 Sep 2024 23:43:23 +0000
Message-ID: <341921.r2305254568@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#pullrequestreview-2305254568
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need `langchain-huggingface==0.1.0` as it's rebuilt by these changes and won't accept langchain-core 0.3.0 until it's updated. (Used by langchain-openai and langchain-azure-dynamic sessions at least).
