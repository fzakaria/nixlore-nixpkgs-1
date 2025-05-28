From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: 4.42.120 -> 4.44.59
Date: Wed, 28 May 2025 19:03:34 +0000
Message-ID: <404906.c2917334012@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906#issuecomment-2917334012
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim would you do another version bump? 

Version `4.44.63` is available. Diff:

```
@@ -46,14 +45,14 @@ let

   pname = "slack";

-  x86_64-darwin-version = "4.42.120";
-  x86_64-darwin-sha256 = "17sam5z3f1x75ay9vm34is64r18h26lr03qrdw5ajvcgdvdqyanp";
+  x86_64-darwin-version = "4.44.63";
+  x86_64-darwin-sha256 = "00vfmrjjjvw0x92yxyb693c6f4ml1l9zkwhksr3rx2l5p7naily4";

-  x86_64-linux-version = "4.42.120";
-  x86_64-linux-sha256 = "1wmxd7z742z3xvq85293kwr99vvdvczv6q32l7mrm2vp9gjyr0pz";
+  x86_64-linux-version = "4.44.63";
+  x86_64-linux-sha256 = "1pyp2jzwn6ayl0bmgwqnf1gw5hqdq3gfk71qp1mb1vcmwywlj5rr";

-  aarch64-darwin-version = "4.42.120";
-  aarch64-darwin-sha256 = "0cry2f2pwkyn6rhdh7q9lfxcibz6izlwfhif3pqjv8pishn21afp";
+  aarch64-darwin-version = "4.44.63";
+  aarch64-darwin-sha256 = "1mvmiv298irh50k7s71j734sm92l572ybhrkwzycdhjbf7rn81yq";

   version =
     {
```
