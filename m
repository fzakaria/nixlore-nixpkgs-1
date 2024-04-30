From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Tue, 30 Apr 2024 17:25:19 +0000
Message-ID: <286267.c2086118907@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-2086118907
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think we need a longer discussion about the status of the JDK in nixpkgs. It's a quite large and important ecosystem, but it feels like a second-class citizen in nixpkgs. This PR solves the most urgent issues, which is to at least have recent versions. In my opinion, the next step would be to start adding scripts to automatically update the versions (see #306616).

In the long run, we should try to simplify the JDK infrastructure. For example, if we are able to compile OpenJDK for macOS, we could probably remove the JDK Zulu builds.

Some food for thought: maybe we should consider creating a JDK team on nixpkgs, similar to the CUDA team.
