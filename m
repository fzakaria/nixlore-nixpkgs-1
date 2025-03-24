From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 20:59:46 +0000
Message-ID: <383256.r2711648269@nixpkgs.nixlore.dev>
In-Reply-To: <383256@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#pullrequestreview-2711648269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but I'm not fluent in JavaScript, I just added a small change to this script for `file://` URLs. I still would like to help as much as I can, and the main thing that bothers me is the coupling of the semantic and small changes which may or may not be justified (I don't know this particularities well enough to judge), to the changes that actually contribute the functionality you desire.
