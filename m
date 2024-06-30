From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Sun, 30 Jun 2024 20:19:09 +0000
Message-ID: <310466.c2198716592@nixpkgs.nixlore.dev>
In-Reply-To: <310466@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2198716592
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's discuss a bit the policy you'd like to enforce:

- What JDK packages are considered deprecated and which are considered EOL? Is there a place in which upstream defines this?
- Does "deprecated" in this context defines a package which is dangerous to use? Perhaps we should use a `lib.warn` in `aliases.nix` to warn our users?
- If "deprecated" simply means that upstream support will end soon, how seen? And how is that different from "LTS"? 
- I noticed you added a few versions to the `knownVulnerabilities` list in https://github.com/NixOS/nixpkgs/pull/314380 - what would be the point of an exorcism PR if we keep expressions of old, EOL, potentially vulnerable openjdk versions?
