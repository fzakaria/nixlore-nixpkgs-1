From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.8.1 -> 5.0.0
Date: Sun, 22 Dec 2024 19:51:21 +0000
Message-ID: <367238.c2558576211@nixpkgs.nixlore.dev>
In-Reply-To: <367238@nixpkgs.nixlore.dev>
References: <367238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2558576211
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The database schema gets updated each version and is generally backward incompatible. The project does not test backward compatibility. You can argue with the general approach all you want, but its been like this for a long time. If you'd like to do the dev work and testing needed to change the behavior that'd be great.

I am not sure to get what you mean, but in my original message, I meant that I agree with you. I don't feel like we should duplicate versions of packages in nixpkgs as soon as a major / breaking-changes release happens.
