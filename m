From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Tue, 23 Jul 2024 01:44:59 +0000
Message-ID: <329015.c2244093799@nixpkgs.nixlore.dev>
In-Reply-To: <329015@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#issuecomment-2244093799
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should i open a new issue to replace og curl-impersonate with the fork one?

No need, I've just done so: #329301

Though I'm surprised you're getting errors with `'Chrome-100'` since I did test that prior to my comment.

EDIT: and it seems to work with the example provided as well:

```
$ result/bin/yt-dlp --impersonate 'Chrome-100' "https://sample-videos.com/video321/mp4/720/big_buck_bunny_720p_30mb.mp4"
[generic] Extracting URL: https://sample-videos.com/video321/mp4/720/big_buck_bunny_720p_30mb.mp4
[generic] big_buck_bunny_720p_30mb: Downloading webpage
[info] big_buck_bunny_720p_30mb: Downloading 1 format(s): mp4
[download] Destination: big_buck_bunny_720p_30mb [big_buck_bunny_720p_30mb].mp4
[download] 100% of   30.03MiB in 00:00:04 at 7.41MiB/s
```
