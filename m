From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 09:41:02 +0000
Message-ID: <417463.c2979673788@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979673788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... big problem now:

```
Unhandled error: HttpError: API rate limit exceeded for installation.
```

And this seems to now affect *all* CI jobs, not just the label job. That's... bad.

I disabled the label workflow and will reach out to GitHub Support ASAP.

Edit: Seems to be lifted again already, jobs are starting to pass again, so won't contact support. Still: We gotta be careful about the api requests with this job.
