From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to generate lock file when building Android app with gradle
Date: Sun, 15 Dec 2024 13:59:32 +0000
Message-ID: <365086.c2543885040@nixpkgs.nixlore.dev>
In-Reply-To: <365086@nixpkgs.nixlore.dev>
References: <365086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365086#issuecomment-2543885040
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the error states that `:debugAndroidTestCompileClasspath` did not resolve correctly. What happens when you try to execute that gradle task in Android Studio? (you may need to activate "sync all tasks" somewhere)
