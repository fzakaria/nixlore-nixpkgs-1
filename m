From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_latest: 23.11.0 -> 24.0.0-rc.2
Date: Wed, 09 Apr 2025 08:37:03 +0000
Message-ID: <395431.c2788801326@nixpkgs.nixlore.dev>
In-Reply-To: <395431@nixpkgs.nixlore.dev>
References: <395431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395431#issuecomment-2788801326
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt can you clarify what you'd like to see on 25.05 wrt `nodejs_latest` and `nodejs_23` if this PR is not ready in time for the cutoff? I understand you present the best case scenario, but given how tight the timeline is, we should discuss what we want to happen if we leave the happy path (FWIW I think it'd be wiser not to wait and land this as is, it's easy enough to PR the `nodejs_24` version bump once the actual 24.0.0 is released, and since this is targeting `staging`, it should be plenty of time to make the update before even `unstable` is affected)
