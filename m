From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud*: build from source
Date: Tue, 06 May 2025 19:18:36 +0000
Message-ID: <354035.c2855658124@nixpkgs.nixlore.dev>
In-Reply-To: <354035@nixpkgs.nixlore.dev>
References: <354035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354035#issuecomment-2855658124
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to be aware that the release archive is not the same as just the sources plus dependencies plus npm build. It should be doable to reproduce it mostly, but I fear they might drift apart unnoticed in the future leading to problems down the road.
