From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: don't treat absolute paths without known suffix as library
Date: Tue, 24 Dec 2024 07:48:59 +0000
Message-ID: <367206.c2560790900@nixpkgs.nixlore.dev>
In-Reply-To: <367206@nixpkgs.nixlore.dev>
References: <367206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367206#issuecomment-2560790900
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, is upstream aware of this at all?
> 
> Not yet, […]

Just FYI @K900: I just posted [a comment](https://bugreports.qt.io/browse/QTBUG-126773?focusedId=851206&page=com.atlassian.jira.plugin.system.issuetabpanels%3Acomment-tabpanel#comment-851206) in the original [upstream issue](https://bugreports.qt.io/browse/QTBUG-126773) that was targeted by the mentioned upstream commit to ask whether prepending the `-l` also to absolute paths was intended. I'll update this thread when I hear back from them.
