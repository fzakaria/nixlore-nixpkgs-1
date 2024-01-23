From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Tue, 23 Jan 2024 22:04:21 +0000
Message-ID: <282912.c1906995576@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1906995576
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this. I've been working on it here and there for the past week and have been struggling.

The [release notes](https://github.com/healthchecks/healthchecks/releases/tag/v3.1) mention upgrading to django 5, but I wasn't able to figure this out -- pytest-django seems to rely on django 4 and fail. Do you think it would be good to follow upstream in this regard?
