From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Django 3 End-of-life
Date: Sun, 24 Mar 2024 04:12:20 +0000
Message-ID: <262907.c2016687195@nixpkgs.nixlore.dev>
In-Reply-To: <262907@nixpkgs.nixlore.dev>
References: <262907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262907#issuecomment-2016687195
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

End of life has been pushed back to the end of April 2024. My plan for 24.05 is to keep `django_3` around, but mark it with 

```
  meta.knownVulnerabilities = [ "Django 3 has reached its end of life on 2024-04-30. And here some URL for context." ]
```

Also we seem to have two new consumers, since this issue was opened.

- [x] seahub (@greizgh, @schmittlauch)
- [ ] ntfy (@kamilchm) https://github.com/NixOS/nixpkgs/pull/376764
