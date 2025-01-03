From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Fri, 03 Jan 2025 05:47:26 +0000
Message-ID: <353990.c2568721290@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2568721290
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this lovely message in GNOME's Gitlab PR's, https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5062

```
 environment.sessionVariables = {
    "GDK_DISABLE" = "gles-api";
  };
```

Fixes most issues.
