From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: fix metric submission
Date: Sun, 19 Nov 2023 11:06:29 +0000
Message-ID: <268342.r1738599703@nixpkgs.nixlore.dev>
In-Reply-To: <268342@nixpkgs.nixlore.dev>
References: <268342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268342#pullrequestreview-1738599703
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't test this for a few days, but given this is included in the default build tags upstream (https://github.com/DataDog/datadog-agent/blob/adf3b79bee13b698882b567968d7f3ac82b3425b/tasks/build_tags.py#L77) I'm happy in theory.

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
