From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Mon, 28 Jul 2025 17:50:50 +0000
Message-ID: <266880.c3128352356@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#issuecomment-3128352356
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am getting:
```
       > /build/source/db/schema.rb:158:in block in <main>'
       > /build/source/db/schema.rb:13:in <main>'
       > /build/source/config/initializers/migrate.rb:4:in block in <main>'
       > /build/source/config/environment.rb:7:in <main>'
       >
       > Caused by:
       > SQLite3::SQLException: unrecognized token: ":": (SQLite3::SQLException)
       > CREATE UNIQUE INDEX "index_document_generation_events_on_submitter_id_and_event_name" ON "document_generation_events" ("submitter_id", "event_name") WHERE ((event_name)::text = ANY ((ARRAY['start'::character varying, 'complete'::character varying])::text[]))
```
