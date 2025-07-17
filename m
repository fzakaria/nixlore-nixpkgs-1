From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.133.0 -> 1.134.0
Date: Thu, 17 Jul 2025 15:56:19 +0000
Message-ID: <425448.c3084593331@nixpkgs.nixlore.dev>
In-Reply-To: <425448@nixpkgs.nixlore.dev>
References: <425448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425448#issuecomment-3084593331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was specifically looking at https://github.com/element-hq/synapse/pull/18553/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711L283

yep, so we drop the optional user-search feature and pyicu completely.
