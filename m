From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Fri, 29 Nov 2024 20:12:46 +0000
Message-ID: <349284.c2508572446@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#issuecomment-2508572446
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can execute a PRQL query using the existing database prompt (press ;). A query is interpreted as PRQL if it starts with the [from](https://prql-lang.org/book/reference/data/from.html) keyword. After from, the database table should be provided. The table for the focused log message will be suggested by default. You can accept the suggestion by pressing TAB. To add a new stage to the pipeline, enter a pipe symbol (|), followed by a [PRQL transform](https://prql-lang.org/book/reference/stdlib/transforms/index.html) and its arguments. In addition to the standard set of transforms, lnav provides some convenience transforms in the stats and utils namespaces. For example, stats.count_by can be passed one or more column names to group by and count, with the result sorted by most to least.

https://lnav.org/2024/03/29/prql-support.html

In a version with no support you get

```
✘ error: PRQL is not supported in this build
```
