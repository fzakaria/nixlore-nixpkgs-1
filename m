From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Wed, 30 Oct 2024 10:25:02 +0000
Message-ID: <349765.c2446475135@nixpkgs.nixlore.dev>
In-Reply-To: <349765@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#issuecomment-2446475135
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since CI passed before and I only added a small patch, I won't wait for CI again.

```patch
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://git.savannah.nongnu.org/git/c-intro-and-ref.git";
-  };
+  passthru.updateScript = unstableGitUpdater { };
```
