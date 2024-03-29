From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd (tests timeout)
Date: Fri, 29 Mar 2024 15:22:43 +0000
Message-ID: <299111.c2027380064@nixpkgs.nixlore.dev>
In-Reply-To: <299111@nixpkgs.nixlore.dev>
References: <299111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299111#issuecomment-2027380064
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change is in unstable, I still get the timeout error:

```
Ok:                 512 
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            1   
```

As for the output of tests, I cant pinpoint which test is timeout-ing. I guess I need more coffee to parse the test output.
