From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix hardeningCFlags
Date: Tue, 05 Nov 2024 19:17:13 +0000
Message-ID: <340586.c2457970348@nixpkgs.nixlore.dev>
In-Reply-To: <340586@nixpkgs.nixlore.dev>
References: <340586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340586#issuecomment-2457970348
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The Swift wrapper is somewhat awkwardly forked from `cc-wrapper`, so I think there are a lot of issues like this. Probably we will either have to teach `cc-wrapper` about Swift or otherwise detach it more fully.
