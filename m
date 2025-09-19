From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 17:14:29 +0000
Message-ID: <397284.c3313030494@nixpkgs.nixlore.dev>
In-Reply-To: <397284@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#issuecomment-3313030494
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. Now I updated it to fetch the SwiftPM patch from the GitHub PR, and use `substituteInPlace` for the version fixup. I also added a version install check as a basic test the program runs and can output its version correctly.
