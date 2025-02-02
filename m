From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linkding: init at 1.36.0
Date: Sun, 02 Feb 2025 21:53:03 +0000
Message-ID: <341963.c2629573024@nixpkgs.nixlore.dev>
In-Reply-To: <341963@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963#issuecomment-2629573024
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all tests fail with: ([full log](https://paste.fliegendewurst.eu/-ezvCa.log))
```
  - [pid=1621][err] Old Headless mode has been removed from the Chrome binary. Please use the new Headless mode (https://developer.chrome.com/docs/chromium/new-headless) or the chrome-headless-shell which is a standalone implementation of the old Headless mode (https://developer.chrome.com/blog/chrome-headless-shell).
 ```
