From: "adityasaky" <adityasaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sat, 03 Feb 2024 18:31:25 +0000
Message-ID: <285801.c1925423373@nixpkgs.nixlore.dev>
In-Reply-To: <285801@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#issuecomment-1925423373
X-GitHub-Login: adityasaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! gittuf maintainer here.

> I don't know what's going on, is it supposed to work like that?

Yes, we're currently not securing gittuf's repository with gittuf, but the plan is to start soon (https://github.com/gittuf/gittuf/blob/main/docs/roadmap.md#dogfood-gittuf). So gittuf clone is failing because the repo in question is not a gittuf repo.

You can try gittuf clone on our ci-demo repo here: https://github.com/gittuf/ci-demo.

Also, we plan to move from alpha soon as we are beginning to work on how different repositories (including the gittuf repo itself) can start using gittuf.
